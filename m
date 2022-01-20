From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Thu, 20 Jan 2022 13:12:27 +0000
Message-ID: <155669.c1017492067@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#issuecomment-1017492067
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just looking at the signature again and thinking of how it'd be used, as it stands now it doesn't feel like it'd be a great improvement over the current verbosity. you'd still have quite a block:
```
package = mkPackageOption {
  name = "Package";
  inherit pkgs;
  default = "package";
};
```
this would generate the `defaultText` you wouldn't get for free otherwise of course, but it's still a bit too much to call it "convenient". maybe if it were
```
package = mkPackageOption pkgs "Package" {
  default = "package";
};
```

don't know, honestly. maybe attacking `user` and `group` options first would be better to establish a pattern of how these things could look and what they'd do. :thinking: any thoughts?
