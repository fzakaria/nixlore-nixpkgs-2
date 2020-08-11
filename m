From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nomad built with nix is unable to load CNI plugins built with nix
Date: Tue, 11 Aug 2020 16:54:52 +0000
Message-ID: <95175.c672089302@nixpkgs.nixlore.dev>
In-Reply-To: <95175@nixpkgs.nixlore.dev>
References: <95175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95175#issuecomment-672089302
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpcloud The error message you're getting is because you're passing your CNI Dir as the nomad `plugin_dir`, which are two separate configuration options. The nomad_plugin_dir expects binaries to be "real" nomad plugins and implemented with Go Plugin.

CNI is a bit of a special case and instead requires the [`cni_path`](https://www.nomadproject.io/docs/configuration/client#cni_path) and [`cni_config_dir`](https://www.nomadproject.io/docs/configuration/client#cni_config_dir) client configuration values to be set instead
