From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump R packages
Date: Thu, 06 May 2021 18:00:02 +0000
Message-ID: <121819.c833739611@nixpkgs.nixlore.dev>
In-Reply-To: <121819@nixpkgs.nixlore.dev>
References: <121819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121819#issuecomment-833739611
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So uhh. Testing this thing... Anyone have thoughts on a good way to build all of these R packages and compare the failing ones to ones that were failing before this update? (Failing build of RPostgres is what led me down this road in the first place).

The stuff I am concerned with works now, for what that's worth (in that the below definition excerpt builds).
```
    (pkgs.rWrapper.override{
      packages = with pkgs.rPackages; [
        DatabaseConnector
        DBI
        readr
        RPostgres
      ];
    })
```
