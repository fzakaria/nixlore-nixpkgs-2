From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Mon, 28 Sep 2020 01:59:36 +0000
Message-ID: <97702.c699728554@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-699728554
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For one, I think the interface should be
```nix
{
  systemd.tmpfiles.paths = {
    "/tmp".d = {
      mode = "1777";
      age = "10d";
    };
}
```

This corresponds to "declaring a set of rules for a file", which makes much more sense than the other way around (`d."/tmp"`), which would be "Declaring a set of files for a rule".

---

But now I wonder: Can't we create a more descriptive API for this? And could we perhaps create an abstraction that doesn't rely on `tmpfiles`?

How about something like
```nix
{
  pathOperations = {
    "/tmp" = {
      type = "directory";
      setMode = "1777";
      cleanEvery = "10d";
    };
    "/var/lib/foo" = {
      type = "directory";
      setUserRecursive = "foo";
      # Only run when /var/lib/foo isn't owned by foo
      condition.user.foo = false;
    };
    "/home/paul" = {
      setUser = "paul";
      copyFrom = ./home-skeleton;
      condition.exists = false;
  };
}
```

I think there's a lot of potential to make a much better user interface.
