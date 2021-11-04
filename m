From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify RFC42 settings declarations using circular programs
Date: Thu, 04 Nov 2021 03:49:32 +0000
Message-ID: <144216.c960433100@nixpkgs.nixlore.dev>
In-Reply-To: <144216@nixpkgs.nixlore.dev>
References: <144216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144216#issuecomment-960433100
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something that can also be done is instead of using .source, .text could be used

```nix
let 
  config = format.output cfg.settings; # .output would need to be added
in
 {
   environment.etc."bla.json".text = config;
 }
```
