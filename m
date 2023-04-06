From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 18:04:46 +0000
Message-ID: <222266.c1499433406@nixpkgs.nixlore.dev>
In-Reply-To: <222266@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#issuecomment-1499433406
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest push, I switched from
```
  src = fetchPypi {
    pname = "meraki_cli";
    inherit version;
    hash = "sha256-YOyeovqRqt6ZMXgLnIxRvPkcW259K8NIBGdb3PwjkMg=";
  };
```
to 
```
  src = fetchFromGitHub { # We could use fetchFromPypi but it is missing files needed for tests to pass.
    rev = "cab0f5e9aa63709ece96ed445e73a951c736ba95";
    repo = "meraki-cli";
    owner = "PackeTsar";
    pname = "meraki_cli";
    inherit version;
    hash = "sha256-eBZKbotzGl+vqQROjwkbQpTl0epy+1kF2hZLH5qMiKo=";
  };
```

The latter has working tests, but there are no tags in the repo. I'm not sure which is preferred.
