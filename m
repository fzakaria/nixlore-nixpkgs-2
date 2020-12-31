From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: add update.sh script
Date: Thu, 31 Dec 2020 23:49:35 +0000
Message-ID: <108080.c753226966@nixpkgs.nixlore.dev>
In-Reply-To: <108080@nixpkgs.nixlore.dev>
References: <108080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108080#issuecomment-753226966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you will probably just want to add this to the derivation:
```
  passthru = {
    updateScript = nix-update-script {
      attrPath = pname;
    };
  };
```
