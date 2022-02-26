From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 13.8.0 -> 13.9.1
Date: Sat, 26 Feb 2022 19:20:23 +0000
Message-ID: <152116.r894433806@nixpkgs.nixlore.dev>
In-Reply-To: <152116@nixpkgs.nixlore.dev>
References: <152116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152116#pullrequestreview-894433806
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think in the meantime, `log4j` mitigation happened by removing the class from the Mediathekview zip file. If the jre is updated (#140364), we should probably remove this line again:

```
    # log4j mitigation, see https://logging.apache.org/log4j/2.x/security.html
    zip -d MediathekView.jar org/apache/logging/log4j/core/lookup/JndiLookup.class
```
