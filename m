From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 13:28:30 +0000
Message-ID: <136897.rc702902732@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#discussion_r702902732
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother-9020cdw/default.nix b/pkgs/misc/cups/drivers/brother-9020cdw/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    sha256 = "04yqm1qv9p4hgp1p6mqq4siygl4056s6flv6kqln8mvmcr8zaq1s";
> +  };
> +
> +  model = "dcp9020cdw";
> +
> +in
> +stdenv.mkDerivation {
> +  name = "cups-brother-${model}";

`pname` + `version` is recommended here, you may check https://github.com/NixOS/nixpkgs/issues/103997 for more details.

```suggestion
  pname = "cups-brother-${model}";
  inherit version;
```
