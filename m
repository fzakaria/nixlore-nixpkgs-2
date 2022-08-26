From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Frog cannot launch
Date: Fri, 26 Aug 2022 10:55:52 +0000
Message-ID: <188331.c1228352088@nixpkgs.nixlore.dev>
In-Reply-To: <188331@nixpkgs.nixlore.dev>
References: <188331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188331#issuecomment-1228352088
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, I was able to build and run the app in commit f034b56 (I also rebuild it with `nix build --rebuild` just to double check).

![image](https://user-images.githubusercontent.com/34962634/186888062-9ffbd7aa-e87e-4171-bf94-93bf89fe8415.png)

Though, it does fail to build and run in recent revisions (at least in 2ae8a945fb63714db951c4304135601cc18fd261). It needs to apply #186056 to be able to build. Running it however gives me the following error:
```
Traceback (most recent call last):
  File "/nix/store/dbj4kjghs1gbgr39c1wbrg0fkak08b4h-gnome-frog-1.1.3/bin/.frog-wrapped", line 61, in <module>
    sys.exit(main.main(VERSION))
  File "/nix/store/dbj4kjghs1gbgr39c1wbrg0fkak08b4h-gnome-frog-1.1.3/lib/python3.10/site-packages/frog/main.py", line 185, in main
    app = Application(version)
  File "/nix/store/dbj4kjghs1gbgr39c1wbrg0fkak08b4h-gnome-frog-1.1.3/lib/python3.10/site-packages/frog/main.py", line 53, in __init__
    super().__init__(application_id='com.github.tenderowl.frog',
TypeError: gobject `frog+main+Application' doesn't support property `application_id'
```
Not exactly familiar with GTK development but I'll see what I can do. Thank you for reporting!
