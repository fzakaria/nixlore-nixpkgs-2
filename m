From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: handle Docbook inclues in CommonMark
Date: Tue, 07 Sep 2021 13:45:04 +0000
Message-ID: <136987.rc703524375@nixpkgs.nixlore.dev>
In-Reply-To: <136987.patch.c863de29a77c@nixpkgs.nixlore.dev>
References: <136987@nixpkgs.nixlore.dev> <136987.patch.c863de29a77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136987#discussion_r703524375
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/md-to-db.sh b/nixos/doc/manual/md-to-db.sh
> @@ -24,15 +24,19 @@ mapfile -t MD_FILES < <(find . -type f -regex '.*\.md$')
>  for mf in ${MD_FILES[*]}; do
>    if [ "${mf: -11}" == ".section.md" ]; then
>      mkdir -p $(dirname "$OUT/$mf")
> +    OUTFILE="$OUT/${mf%".section.md"}.section.xml"
>      pandoc "$mf" "${pandoc_flags[@]}" \
> -      -o "$OUT/${mf%".section.md"}.section.xml"
> +      -o "$OUTFILE"
> +    grep -q -m 1 "xi:include" "$OUTFILE" && sed -i 's|xmlns:xlink="http://www.w3.org/1999/xlink"| xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude"|' "$OUTFILE"

Ah. I see!
