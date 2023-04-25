From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i2pd module options map to outdated configuration, has no extraConfig or configFile option
Date: Tue, 25 Apr 2023 19:43:15 +0000
Message-ID: <228182.c1522324869@nixpkgs.nixlore.dev>
In-Reply-To: <228182@nixpkgs.nixlore.dev>
References: <228182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228182#issuecomment-1522324869
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround you could write your own config with `pkgs.writeText` and set `systemd.services.i2pd.serviceConfig.ExecStart` to include that config.

Also, the NixOS i2pd module does a manual mapping to an INI file with a few sectionless ("global") parameters. The module could more efficiently use freeform settings and `pkgs.formats.ini`, except `pkgs.formats.ini` does not currently support writing an INI file with sectionless "global" parameters. PR #228051 adds global parameter support to `pkgs.formats.ini` which I have used locally to convert the module to freeform type options.
