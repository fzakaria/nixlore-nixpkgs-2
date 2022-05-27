From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.23.1 -> 0.28.1
Date: Fri, 27 May 2022 12:24:54 +0000
Message-ID: <170534.c1139569909@nixpkgs.nixlore.dev>
In-Reply-To: <170534@nixpkgs.nixlore.dev>
References: <170534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170534#issuecomment-1139569909
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newest version fails to compile because it tries to download data at build time:
```
error: failed to run custom build command for `lindera-ipadic v0.12.6`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/lindera-ipadic-25c81d6fb8bc2bba/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=Cargo.toml

  --- stderr
  Error: Transport(Transport { kind: Dns, message: Some("resolve dns name 'jaist.dl.sourceforge.net:80'"), url: Some(Url { scheme: "http", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("jaist.dl.sourceforge.net")), port: None, path: "/project/mecab/mecab-ipadic/2.7.0-20070801/mecab-ipadic-2.7.0-20070801.tar.gz", query: None, fragment: None }), source: Some(Custom { kind: Uncategorized, error: "failed to lookup address information: Temporary failure in name resolution" }) })
```

This is already fixed in lindera 0.13 (https://github.com/lindera-morphology/lindera/pull/188).
Upstream recently updated to that version (https://github.com/meilisearch/charabia/pull/105), so the next release of millisearch might fix this issue.
