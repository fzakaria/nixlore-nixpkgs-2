From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 0.11.5 -> 0.11.6
Date: Mon, 12 Jun 2023 23:27:56 +0000
Message-ID: <231911.c1588244488@nixpkgs.nixlore.dev>
In-Reply-To: <231911@nixpkgs.nixlore.dev>
References: <231911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231911#issuecomment-1588244488
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just succeeded to build successfully pixelfed with the new PHP builder, here's what the derivation look like:

```nix
{ lib
, fetchFromGitHub
, php
, nixosTests
, dataDir ? "/var/lib/pixelfed"
, runtimeDir ? "/run/pixelfed"
}:

php.buildComposerProject (finalAttrs: {
  pname = "pixelfed";
  version = "0.11.6";

  # GitHub distribution does not include vendored files
  src = fetchFromGitHub {
    owner = "pixelfed";
    repo = "pixelfed";
    rev = "v${finalAttrs.version}";
    hash = "sha256-gWsvPBqMeKnks3U1839NF3HOovSmhczMc4Vtuf4dxdY=";
  };

  vendorHash = "sha256-bZHfgqV5F7wqnBmOnQfRzpZuePCPYYhmbD6pDF97PvE=";

  postInstall = ''
    rm -R $out/share/php/pixelfed/bootstrap/cache
    # Move static contents for the NixOS module to pick it up, if needed.
    mv $out/share/php/pixelfed/bootstrap $out/share/php/pixelfed/bootstrap-static
    mv $out/share/php/pixelfed/storage $out/share/php/pixelfed/storage-static
    ln -s ${dataDir}/.env $out/share/php/pixelfed/.env
    ln -s ${dataDir}/storage $out/share/php/pixelfed/
    ln -s ${dataDir}/storage/app/public $out/share/php/pixelfed/public/storage
    ln -s ${runtimeDir} $out/share/php/pixelfed/bootstrap
    chmod +x $out/share/php/pixelfed/artisan
  '';

  passthru.tests = { inherit (nixosTests) pixelfed; };

  meta = with lib; {
    description = "A federated image sharing platform";
    license = licenses.agpl3Only;
    homepage = "https://pixelfed.org/";
    maintainers = with maintainers; [ raitobezarius ];
    platforms = php.meta.platforms;
  };
})
```

The PHP Builder PR is looking for some fresh eyes and people to review it. It's been more than 2 months that I'm working on it and a some new eyes on it would be very welcome.
