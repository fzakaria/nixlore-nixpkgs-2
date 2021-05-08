From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 05:42:29 +0000
Message-ID: <121713.c835118144@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835118144
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added two commits:

- 306be8d: This does as described above.  It changes the `buildstatus` field from `Int` to `Maybe Int`.  When getting the `buildstatus` from Hydra, if the build hasn't finished running, then `buildstatus` will be `Nothing`.  

    Alternatively, we could have this script check on startup to see if there are any unfinished builds on Hydra and just immediately error out.  I imagine that we don't actually want to be running this script if the latest Hydra evaluation has not fully finished running.

    I'm completely okay with this commit being dropped and replaced by something that explicitly checks that we have no unfinished jobs.

- 8df0bcb: Output a few logs to the console about what is going on when running `get-report`.  This first outputs a line like `Fetching 18924 builds from Hydra...`, and then outputs a line like `Working on fetching build 600...` every 100 builds.

    This makes it a little easier to see how far the script has progressed.

    I'd be completely fine with changing the output frequency (for instance, making it output a log every 1000 builds instead of every 100).

---------------------------------

Also, when running this locally, I got the following exception which caused the script to fail:

```
hydra-report.hs: VanillaHttpException (HttpExceptionRequest Request {
  host                 = "hydra.nixos.org"
  port                 = 443
  secure               = True
  requestHeaders       = [("Accept","application/json")]
  path                 = "/build/142727541"
  queryString          = ""
  method               = "GET"
  proxy                = Nothing
  rawBody              = False
  redirectCount        = 10
  responseTimeout      = ResponseTimeoutDefault
  requestVersion       = HTTP/1.1
}
 ConnectionTimeout)
```

This might have been discussed above, but we might need some sort of retry-on-failure logic if there is a chance that the responses from Hydra will fail.
