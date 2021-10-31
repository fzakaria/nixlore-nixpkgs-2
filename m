From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: create boot entries for specialisations
Date: Sun, 31 Oct 2021 11:28:18 +0000
Message-ID: <108338.rc739796430@nixpkgs.nixlore.dev>
In-Reply-To: <108338.patch.13fad0f81b2b@nixpkgs.nixlore.dev>
References: <108338@nixpkgs.nixlore.dev> <108338.patch.13fad0f81b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108338#discussion_r739796430
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -145,7 +159,15 @@ def get_generations(profile: Optional[str] = None) -> List[Tuple[Optional[str],
>      gen_lines.pop()
>  
>      configurationLimit = @configurationLimit@
> -    return [ (profile, int(line.split()[0])) for line in gen_lines ][-configurationLimit:]
> +    return [ (profile, int(line.split()[0]), None) for line in gen_lines ][-configurationLimit:]
> +
> +
> +def get_specialisations(profile, generation, _):

I just guessed types here. Please fill in the correct ones:

```suggestion
def get_specialisations(profile: str, generation: int, _) -> List[Tuple[str, int, ?]]:
```
