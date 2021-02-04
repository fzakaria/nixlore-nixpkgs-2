From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-kafka: init at v0.2.12
Date: Thu, 04 Feb 2021 10:43:56 +0000
Message-ID: <111301.c773212043@nixpkgs.nixlore.dev>
In-Reply-To: <111301@nixpkgs.nixlore.dev>
References: <111301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111301#issuecomment-773212043
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rguevara84 Sorry for pointing you in the wrong direction. I thought we could override these attribute but as @kalbasit points out, and having looked at the [Go module builder](https://github.com/nixos/nixpkgs/tree/993bbf7581527a8be13713e34d495127a9fc88d9/pkgs/development/go-modules/generic/default.nix) source, it doesn't seem to be the case.

Providing support to these attributes in the JSON would be nice as I'm sure other providers will have this issue. You will have to update the function to accept the attributes [here](https://github.com/nixos/nixpkgs/blob/993bbf7581527a8be13713e34d495127a9fc88d9/pkgs/applications/networking/cluster/terraform-providers/default.nix#L19), and their default value [here](https://github.com/nixos/nixpkgs/blob/993bbf7581527a8be13713e34d495127a9fc88d9/pkgs/development/go-modules/generic/default.nix#L21-L25).
