From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 25 Feb 2023 13:55:06 +0000
Message-ID: <216245.r1314524770@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#pullrequestreview-1314524770
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works on my Thinkpad X1 Carbon Gen 7.

```
─❯ sudo howdy add -U adam
Adding face model for the user adam
Enter a label for this new model [Model #2]: 

Please look straight into the camera

Scan complete
Added a new model to adam

~ took 9s 
─❯ doas ls
Identified face as adam
Documents  Downloads  Pictures	bin  git  org  projects  sync  tmp
```

I did have to manually configure the IR emitter, not sure there's a better alternative.

```
─❯ sudo linux-enable-ir-emitter configure
INFO: Ensure to not use the camera during the execution.
INFO: Warning to do not kill the process !
Is the ir emitter flashing (not just turn on) ? Yes/No ? No
ERROR: Impossible to reset the control.
INFO: Please keep this debug in case of issue :
DEBUG: unit: 9, selector: 10, control: 0 8 0 187 187 187 187 187
Is the ir emitter flashing (not just turn on) ? Yes/No ? No
Is the ir emitter flashing (not just turn on) ? Yes/No ? Yes
INFO: The driver has been successfully generated.
```

Using this config:

```
  services.howdy.enable = true;
  services.howdy.settings = {
    video = {
      frame_width = 640;
      frame_height = 320;
    };
  };
  services.linux-enable-ir-emitter.enable = true;
```

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
