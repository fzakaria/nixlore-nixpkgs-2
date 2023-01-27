From: "cognivore" <cognivore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nix-darwin/home-manager] manual-combined.xml fails to validate
Date: Fri, 27 Jan 2023 15:10:39 +0000
Message-ID: <196651.c1406635876@nixpkgs.nixlore.dev>
In-Reply-To: <196651@nixpkgs.nixlore.dev>
References: <196651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196651#issuecomment-1406635876
X-GitHub-Login: cognivore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've weirdly started hitting something like this on my WSL home-manager running 22-x state version. It mentions some darwin XMLs and it's all very confusing. How to disable building `manual-combined` entirely?


Read the code, found the keys. Adding this fixes to `home.nix` the issue:

```
  # Some weird bug
  manual.manpages.enable = false;
  manual.html.enable = false;
  manual.json.enable = false;
```
