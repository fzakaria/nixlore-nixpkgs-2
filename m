From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraUpFlags option
Date: Thu, 27 Jul 2023 20:20:23 +0000
Message-ID: <245570.r1550710560@nixpkgs.nixlore.dev>
In-Reply-To: <245570@nixpkgs.nixlore.dev>
References: <245570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245570#pullrequestreview-1550710560
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm okayish with this PR... but given the small amount of extra flags we can pass to `tailscale`, I'm wondering if it woudn't be a better idea to just add something like:

```nix
runSSh = mkOption {
  description = lib.mdDoc "run an SSH server, permitting access per tailnet admin's declared policy";
  type = types.bool;
  default = false;
};
```

WDYT ?
