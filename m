From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: Make every option optional
Date: Sun, 10 Jan 2021 00:41:27 +0000
Message-ID: <107676.c757391081@nixpkgs.nixlore.dev>
In-Reply-To: <107676@nixpkgs.nixlore.dev>
References: <107676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107676#issuecomment-757391081
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what behavior you're testing to see if this fix it, try this:

```nix
{
  services = {
    xserver = {
      enable = true;
      libinput.enable = true;
      inputClassSections = [
        ''
          Identifier "mouse"
          MatchIsPointer "on"
          Option "AccelProfile" "flat"
        ''
        ''
          Identifier "touchpad"
          MatchIsTouchpad "on"
          Option "NaturalScrolling" "on"
        ''
      ];
    };
  };
}
```

Now this is slightly trick to test since you need a notebook with a touchpad and a external mouse. But what will happen in `master` is that both mouse and touchpad will not have natural scrolling (https://github.com/NixOS/nixpkgs/pull/107676/files#diff-27164ac6e7f2a68c13050fa6e230c23671056d1357c534e79bb1d2969110bddeL103), even if you're explicitly overriding there. Also, mouse will not have the accel profile flat, instead using the default: https://github.com/NixOS/nixpkgs/pull/107676/files#diff-27164ac6e7f2a68c13050fa6e230c23671056d1357c534e79bb1d2969110bddeL28.

Now with my branch, it should work as expected: touchpad will have natural scrolling and mouse will have accel profile flat. More details can be seen in https://github.com/NixOS/nixpkgs/issues/75007.
