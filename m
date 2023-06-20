From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watershot: init at 0.1.2
Date: Tue, 20 Jun 2023 12:21:36 +0000
Message-ID: <238680.rc1235185353@nixpkgs.nixlore.dev>
In-Reply-To: <238680.patch.26e8e6a6719a@nixpkgs.nixlore.dev>
References: <238680@nixpkgs.nixlore.dev> <238680.patch.26e8e6a6719a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238680#discussion_r1235185353
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/watershot/default.nix b/pkgs/applications/misc/watershot/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Kirottu";
> +    repo = "watershot";
> +    rev = "v${version}";
> +    hash = "sha256-8GqO7Y0d+AoYr3Us3FEfNobrQNSw7XyGwmZz5HkVvDg=";
> +  };
> +
> +  cargoLock.lockFile = src + "/Cargo.lock";

That's an IFD (import from derivation), which isn't allowed in nixpkgs.

In rare cases where `cargoLock.lockFile` is needed, because `cargoHash` does not work, the `Cargo.lock` needs to be upstreamed into nixpkgs.

But this isn't the case here :)

```suggestion
  cargoHash = "sha256-yJD7c/I3rwzczcrxbD8sinzP7bjMzhWWAVcCFCsTdeo=";
```
