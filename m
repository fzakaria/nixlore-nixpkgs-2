From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipu6 hardware module
Date: Sat, 08 Apr 2023 19:12:02 +0000
Message-ID: <225292.c1500958660@nixpkgs.nixlore.dev>
In-Reply-To: <225292@nixpkgs.nixlore.dev>
References: <225292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225292#issuecomment-1500958660
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok i got it.
the creation of multiple `v4l2loopback` devices turned out to be a little more complicated.
the outcome now is nice tho: devices get dynamically created and destroyed during runtime.

you can add a test instance like this:
```nix
{ ... }: {
  services.v4l2-relayd.instances.test = {
    enable = true;
    cardLabel = "TEST";
    input.pipeline = "videotestsrc";
  };
}
```
