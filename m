From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine (with mingw support)
Date: Sat, 14 Nov 2020 20:13:03 +0000
Message-ID: <103102.c727259444@nixpkgs.nixlore.dev>
In-Reply-To: <103102@nixpkgs.nixlore.dev>
References: <103102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103102#issuecomment-727259444
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cawilliamson Now that #103358 has been merged you can just use:

```nix
wine.override {
  mingwSupport = true;
}
```

This isn't currently enabled by default or cached, but does this solve your issue? Hopefully we can enable this on the base build once #89793 is merged, and after stripping is enabled.
