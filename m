From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index fix parameter Security default value
Date: Tue, 20 Apr 2021 16:17:30 +0000
Message-ID: <119961.c823412640@nixpkgs.nixlore.dev>
In-Reply-To: <119961@nixpkgs.nixlore.dev>
References: <119961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119961#issuecomment-823412640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> parameter Security is only provided on darwin

Thats wrong. The variable for the package is also available on all other platforms but cannot be build there. Due to lib.optional and nix laziness the package is actually never evaluated and adding ``? null`` would just hide potential issues on darwin.
