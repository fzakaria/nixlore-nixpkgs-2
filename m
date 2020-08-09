From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doppler: init at 3.9.1
Date: Sun, 09 Aug 2020 19:27:27 +0000
Message-ID: <94828.rc467619713@nixpkgs.nixlore.dev>
In-Reply-To: <94828.patch.01069d25cdcf@nixpkgs.nixlore.dev>
References: <94828@nixpkgs.nixlore.dev> <94828.patch.01069d25cdcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94828#discussion_r467619713
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doppler/default.nix b/pkgs/tools/security/doppler/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildFlagsArray = "-ldflags=-X github.com/DopplerHQ/cli/pkg/version.ProgramVersion=v${version}";
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/doppler
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
