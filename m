From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: support top level INI keys
Date: Fri, 16 Apr 2021 11:33:43 +0000
Message-ID: <118925.c821112723@nixpkgs.nixlore.dev>
In-Reply-To: <118925@nixpkgs.nixlore.dev>
References: <118925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118925#issuecomment-821112723
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, a lot of fancy encodings have been proposed, but I kinda didn’t see the most obvious one:

Add a `generators.toINIWithGlobalSection` that takes an attrset like

```
{ 
  globalSection = {
    a = "foo";
    … more non-attrset keys
  };
  sections = {
    … what can be passed to `generators.toINI`
  };
```
