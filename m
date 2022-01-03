From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Mon, 03 Jan 2022 14:16:24 +0000
Message-ID: <153211.r842759437@nixpkgs.nixlore.dev>
In-Reply-To: <153211@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#pullrequestreview-842759437
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some ideas.

I still don't really see the point of the new files (I do see the point in a minimal module list however!) when I could just do this instead:
```nix
{
  eval = import <nixpkgs/lib/eval-config.nix> {
    system = "";
    modules = [ whatever ];
  };
}
```
