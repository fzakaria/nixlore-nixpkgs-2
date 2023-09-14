From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Thu, 14 Sep 2023 16:45:30 +0000
Message-ID: <253548.rc1326252129@nixpkgs.nixlore.dev>
In-Reply-To: <253548.patch.264cd9ebfa0d@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.patch.264cd9ebfa0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1326252129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  preBuild = ''
> +    ${tailwindcss}/bin/tailwindcss -i static/tailwind.css -o static/app.css -m
> +  '';
> +  ldflags = [
> +    "-X codeberg.org/rimgo/rimgo/pages.VersionInfo=${version}"
> +  ];
> +  vendorHash = "sha256-u5N7aI9RIQ3EmiyHv0qhMcKkvmpp+5G7xbzdQcbhybs=";
> +  meta = with lib; {

```suggestion
  version = "1.2.0";

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "rimgo";
    repo = "rimgo";
    rev = "v${version}";
    hash = "sha256-C878ABs978viVtIuv3fPn2F2anOg2GB/+f5jaCO13tc=";
  };

  nativeBuildInputs = [ tailwindcss ];

  preBuild = ''
    tailwindcss -i static/tailwind.css -o static/app.css -m
  '';

  ldflags = [
    "-s"
    "-w"
    "-X codeberg.org/rimgo/rimgo/pages.VersionInfo=${version}"
  ];

  vendorHash = "sha256-u5N7aI9RIQ3EmiyHv0qhMcKkvmpp+5G7xbzdQcbhybs=";

  meta = with lib; {
```
some extra lines improve readability by a lot, putting tailwindcss into nativeBuildInputs fixes cross and adding -s -w reduces the binary size
