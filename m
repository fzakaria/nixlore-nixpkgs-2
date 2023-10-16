From: "ryane" <ryane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: classifier training hangs & times out
Date: Mon, 16 Oct 2023 10:17:00 +0000
Message-ID: <240591.c1764159639@nixpkgs.nixlore.dev>
In-Reply-To: <240591@nixpkgs.nixlore.dev>
References: <240591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240591#issuecomment-1764159639
X-GitHub-Login: ryane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same behavior. The only difference is I am getting stuck at the tags classifier.

```
[2023-10-16 06:10:12,745] [DEBUG] [paperless.classifier] Gathering data from database...
[2023-10-16 06:10:13,159] [DEBUG] [paperless.classifier] 309 documents, 14 tag(s), 1 correspondent(s), 0 document type(s). 1 storage path(es)
[2023-10-16 06:10:13,160] [DEBUG] [paperless.classifier] Vectorizing data...
[2023-10-16 06:10:13,961] [DEBUG] [paperless.classifier] Training tags classifier...
```

It hangs forever here, pegging a single core.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.11 (Tapir), 23.11.20231011.5e4c2ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
