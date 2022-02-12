From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Sat, 12 Feb 2022 08:36:59 +0000
Message-ID: <148906.rc805136280@nixpkgs.nixlore.dev>
In-Reply-To: <148906.rc799930058@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev> <148906.rc799930058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#discussion_r805136280
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -147,26 +147,26 @@ buildHostCmd() {
>      if [ -z "$buildHost" ]; then
>          "$@"
>      elif [ -n "$remoteNix" ]; then
> -        ssh $SSHOPTS "$buildHost" "${maybeSudo[@]}" env PATH="$remoteNix":'$PATH' "$@"
> +        ssh "${SSHOPTS[@]}" "$buildHost" "${maybeSudo[@]}" env PATH="$remoteNix":'$PATH' "$@"

TIL two things:

- `@Q` basically does `printf '%q '` escaping.
- It does the "right thing" even when using `*` rather than `@` to index the whole array:

   ```
   $ bash --noprofile --norc -o xtrace
   bash-5.1$ maybeSudo=(printf '%q\n' 'open     spaces')
   + maybeSudo=(printf '%q\n' 'open     spaces')
   bash-5.1$ set -x -- 'more     spaceeee' 'wiiiide   ooopen    spaaaaces'
   + set -x -- 'more     spaceeee' 'wiiiide   ooopen    spaaaaces'
   bash-5.1$ diff <(ssh 127.0.0.1 "${maybeSudo[*]@Q} env PATH=\"\$PATH\" ${*@Q}") <(ssh 127.0.0.1 "${maybeSudo[@]@Q} env PATH=\"\$PATH\" ${@@Q}")
   + diff /dev/fd/63 /dev/fd/62
   ++ ssh 127.0.0.1 ''\''printf'\'' '\''%q\n'\'' '\''open     spaces'\'' env PATH="$PATH" '\''more     spaceeee'\'' '\''wiiiide   ooopen    spaaaaces'\'''
   ++ ssh 127.0.0.1 ''\''printf'\''' ''\''%q\n'\''' ''\''open     spaces'\'' env PATH="$PATH" '\''more     spaceeee'\''' ''\''wiiiide   ooopen    spaaaaces'\'''
   bash-5.1$ echo $?
   + echo 0
   0
   ```
Basically, the command is different but the result is the same whether you use `${*@Q}` or `${@@Q}`! Thank you!
