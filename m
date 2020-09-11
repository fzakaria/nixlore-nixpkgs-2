From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 11 Sep 2020 11:50:30 +0000
Message-ID: <95880.c691047727@nixpkgs.nixlore.dev>
In-Reply-To: <95880@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#issuecomment-691047727
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that users with existing nixos configurations may resent this as a gratuitous change providing no benefit to them, especially if they need to modify multiple services, or if option merging semantics change. Just my 2c.

---

Related to this PR itself, I have
```
services.postgresql.extraConfig = ''
  session_preload_libraries = 'auto_explain'
  auto_explain.log_min_duration = '5s'
'';
```
Should the postgesql settings option support nested attrsets? E.g.
```
services.postgresql.settings.auto_explain.log_min_duration = "5s";
```
