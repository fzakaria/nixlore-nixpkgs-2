From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ups: add options for essential config files
Date: Sun, 10 Dec 2023 21:21:42 +0000
Message-ID: <213006.c1849088843@nixpkgs.nixlore.dev>
In-Reply-To: <213006@nixpkgs.nixlore.dev>
References: <213006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213006#issuecomment-1849088843
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something has been missed here.  I'm sure the changes are good, and the bit about tripping the "MINSUPPLIES" assertion is true so I knew I had to go looking for something to migrate, however:

- I found the change to the release notes. It was not helpful. 
  - It suggests that the changes are only incompatible for manually-created versions of those files, which I don't have.
  - It doesn't explain what kind of migration is needed, nor give an example of what a new config looks like, and what minimum entries are needed

- I found the commit, and from there this PR.  There's an example here, but again it seems to assume I have any idea what the format of the files being generated is: I don't, I'm just using nixos options.

Again, I have no problem with breaking changes, but there needs to be better information on what I should do.

I have this as my current config, 

```nix
  power.ups = {
    enable = true;
    ups.pw5110 = {
      port = "auto";
      driver = "bcmxcp_usb";
    };
  };
```

what should the new one look like? The example above has some passwords and users, but I don't know what they are and there's no password I'm aware of. If they're now required, can they not be generated automatically (e.g. random) if no specific settings are given?
