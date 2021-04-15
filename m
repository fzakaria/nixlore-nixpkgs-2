From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hasura-cli: `hasura metadata apply` fails due to plugin issues
Date: Thu, 15 Apr 2021 08:05:51 +0000
Message-ID: <113756.c820214578@nixpkgs.nixlore.dev>
In-Reply-To: <113756@nixpkgs.nixlore.dev>
References: <113756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113756#issuecomment-820214578
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela FYI. I have a recipe to fix hasura-cli enough for  `hasura metadata apply`. https://gitlab.com/vasara-bpm/vasara/-/blob/78270a479cd6f0981e946e3058b29fc9ed47a0c4/nix/default.nix#L23 at least for the version packaged in nixpkgs

But using it still requires tricks, because the patched version can only be used once hasura-cli has created its plugins directory:
https://gitlab.com/vasara-bpm/vasara/-/blob/78270a479cd6f0981e946e3058b29fc9ed47a0c4/fixture/Makefile#L10
