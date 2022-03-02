From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-pve-exporter: init at 2.2.2
Date: Wed, 02 Mar 2022 18:22:45 +0000
Message-ID: <159986.rc817978814@nixpkgs.nixlore.dev>
In-Reply-To: <159986.patch.3fa7cc7ac697@nixpkgs.nixlore.dev>
References: <159986@nixpkgs.nixlore.dev> <159986.patch.3fa7cc7ac697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159986#discussion_r817978814
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/pve-exporter.nix b/pkgs/servers/monitoring/prometheus/pve-exporter.nix
> @@ -0,0 +1,32 @@
> [...]
> +    werkzeug
> +  ];
> +
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "pve_exporter" ];
> +
> +  meta = with lib; {

```suggestion
  passthru.tests = {
    inherit (nixosTests.prometheus-exporters) pve;
  };

  meta = with lib; {
```

This is so when the package is changed the tests are automatically run by ofBorg.
