From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 03:00:08 +0000
Message-ID: <121713.c835009221@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835009221
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running this locally and I ended up with an error about JSON from Hydra not being able to be decoded:

```console
$ ./maintainers/scripts/haskell/hydra-report.hs get-report
hydra-report.hs: JsonHttpException "Error in $.buildstatus: parsing Int failed, expected Number, but encountered Null"
```

I'm currently running this script against a Hydra that hasn't completed all the builds for the evaluation of the jobset, so it makes sense that `Build.buildstatus` would be `null`:

![image](https://user-images.githubusercontent.com/64804/117523662-8b5de680-aff4-11eb-9bf8-d83aee548b46.png)

I've fixed this locally.  I'm currently running `hydra-report.hs get-report`.  When it successfully finishes, I'll push my fix for this.
