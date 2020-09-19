From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dual-function-keys: init at 1.1.0
Date: Sat, 19 Sep 2020 21:03:43 +0000
Message-ID: <94097.c695355858@nixpkgs.nixlore.dev>
In-Reply-To: <94097@nixpkgs.nixlore.dev>
References: <94097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94097#issuecomment-695355858
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp Could you take a look at this PR?

How do I test this PR? The NixOS configuration will look something like this:

```
  services.interception-tools = {
    enable = true;
    plugins = [ pkgs.interception-tools-plugins.dual-function-keys ];
    udevmonConfig = ''
        - JOB: "intercept -g $DEVNODE | dual-function-keys -c /home/svend/.dual-function-keys.yaml | uinput -d $DEVNODE"
          DEVICE:
            NAME: AT Translated Set 2 keyboard
      '';
  };


```

But I'm not sure how to get my NixOS to build off a local configuration.
