From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-4_4
Date: Mon, 29 Apr 2024 13:07:11 +0000
Message-ID: <258489.c2082694189@nixpkgs.nixlore.dev>
In-Reply-To: <258489@nixpkgs.nixlore.dev>
References: <258489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258489#issuecomment-2082694189
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I can see FerretDB mentioned here.

I've done investigation in terms of Unifi Controller compatibility with FerretDB. I have managed to properly pair my access point, and do basic configuration with no issues. Have in mind you need to use at least `unify8` package, as it supports the mongo versions up to 7.0: 

> UniFi Network Application 7.5 and newer requires MongoDB 3.6 and Java 17.
> Version 7.5 till 8.0 supports up to MongoDB 4.4.
> Version 8.1 and newer supports up to MongoDB 7.0.

I started working on modifying the NixOS module to optionally allow specifying the database URL, instead of using the packaged one. This, obviously reduces the build time more than significantly :)

The only issue is within the module implementation.
Currently, `unifi` uses `bindPaths` to mount the proper state directories to the service:

https://github.com/NixOS/nixpkgs/blob/7c5f676c7652627a513c849d113279f488cf6fee/nixos/modules/services/networking/unifi.nix#L182-L189

To specify the database URL we need to place following into the `/var/lib/unifi/data/system.properties` file:

```
db.mongo.local=false
db.mongo.uri={{DATABASE_URL}}
statdb.mongo.uri={{DATABASE_URL}}
```

The problem here is when I try to bind the `system.properties` file, it seems that the whole `data` directory is immutable either (read-only). Unifi heavely relies on storing data there, and doesn't work when it cannot write there.

If anyone has an idea how to resolve this issue, I'm eager to finish the implementation (if there're no objections).
