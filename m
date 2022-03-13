From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdboot-builder: fix crash in exception handling
Date: Sun, 13 Mar 2022 13:27:06 +0000
Message-ID: <162252.rc825448769@nixpkgs.nixlore.dev>
In-Reply-To: <162252.rc825448008@nixpkgs.nixlore.dev>
References: <162252@nixpkgs.nixlore.dev> <162252.rc825448008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162252#discussion_r825448769
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -151,7 +154,7 @@ def get_generations(profile: Optional[str] = None) -> List[SystemIdentifier]:
>      gen_lines.pop()
>  
>      configurationLimit = @configurationLimit@
> -    configurations: List[SystemIdentifier] = [ (profile, int(line.split()[0]), None) for line in gen_lines ]
> +    configurations = [SystemIdentifier(profile, int(line.split()[0]), None) for line in gen_lines]

```suggestion
    configurations = [SystemIdentifier(profile=profile, generation=int(line.split()[0]), specialisation=None) for line in gen_lines]
```
