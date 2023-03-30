From: "Alexis211" <Alexis211@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 09:50:40 +0000
Message-ID: <223749.rc1153015682@nixpkgs.nixlore.dev>
In-Reply-To: <223749.rc1152821270@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.rc1152821270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1153015682
X-GitHub-Login: Alexis211
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix

Done, however I had an issue with nullOr types as I need to skip the generation of the TOML directive when they are null, but the TOML generator tried to serialize null as a value (which can't be represented in TOML, so it failed). Anyway I added code to filter nulls by hand, curious to know if there is a better solution.
