From: "FlexW" <FlexW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on startup
Date: Wed, 17 Mar 2021 10:16:29 +0000
Message-ID: <114468.c800963790@nixpkgs.nixlore.dev>
In-Reply-To: <114468@nixpkgs.nixlore.dev>
References: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468#issuecomment-800963790
X-GitHub-Login: FlexW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, Nextcloud desktop client developer here. You get 
````
2021-03-16 14:27:20:144 [ fatal default ]:	ENFORCE: "allow_failure" in file /build/source/src/common/ownsql.cpp, line 265 with message: SQLITE Prepare error
````
if your sync database does not have the layout the client expects. That might happen if you downgrade. To recover from such a case you need to delete the sync db. That are the files `.sync_*` in the folder you want to sync. Removing the configuration should be in general not necessary.
