From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pww: init at 0.0.6
Date: Thu, 08 Jun 2023 06:32:14 +0000
Message-ID: <236075.rc1222517568@nixpkgs.nixlore.dev>
In-Reply-To: <236075.patch.f7aaef709a92@nixpkgs.nixlore.dev>
References: <236075@nixpkgs.nixlore.dev> <236075.patch.f7aaef709a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236075#discussion_r1222517568
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/pww/default.nix b/pkgs/tools/wayland/pww/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  postInstall = ''
> +    wrapProgram $out/bin/${pname} \
> +      --prefix PATH : "${lib.makeBinPath [ playerctl ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Utility wrapper around playerctl";
> +    homepage = "https://github.com/abenz1267/pww";

Upstream's changelogs are a little thin. Let's add it to allow tools (e.g., `nix-update`) to enrich the commit message.

```suggestion
    homepage = "https://github.com/abenz1267/pww";
    changelog = "https://github.com/abenz1267/pww/releases/tag/v${version}";
```
