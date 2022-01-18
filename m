From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Tue, 18 Jan 2022 02:32:27 +0000
Message-ID: <153255.c1015018201@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#issuecomment-1015018201
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 
(assuming you've rebased to incorporate jonringer's fixes)

For `cmapy`:

```nix
{
  # ...
  postPatch = ''
    sed -i 's/opencv-python/opencv/' setup.py
  '';
}
```

Same with `requirements.txt` in `fake-backgroudn-webcam`, this should solve the opencv issues. But it seems that next you'll have to package google's `mediapipe`
