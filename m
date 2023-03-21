From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phoronix-test-suite: the test did not produce a result
Date: Tue, 21 Mar 2023 17:03:39 +0000
Message-ID: <221910.c1478271645@nixpkgs.nixlore.dev>
In-Reply-To: <221910@nixpkgs.nixlore.dev>
References: <221910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221910#issuecomment-1478271645
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In phoronix-test-suite at least the test unigine-heaven fails, probably others too.
> 
> Yes, many tests fail. Often because they need additional dependencies. I don't think it's a good idea to add many dependencies, so every test works.
> 
> Instead, i think it would make sense to document how to run tests that need specific dependencies.
> 
> What do you think?
> 
> Would you rather download many dependencies, even if you don't need them or have to look up documentation to get specific tests working?

I think documentation is a good option.

Another one would be to make the package modular, as in it can take arguments depending on which benchmark we want to have like `phoronix-test-suite { unigine-heaven }`. Or it could be a plugin-like type of package, such as we have for other software:
```
(unstable.wrapOBS {
      plugins = [
        obs-studio-plugins.obs-backgroundremoval
        #obs-ndi
      ];
})
```
or
```
(rstudioWrapper.override { packages = with rPackages;
    [
      rsm # response surface methodology
      Rcmdr # a gui for R
      RcmdrPlugin_DoE # Design of Experiements plugin
      sem rmarkdown rgl multcomp markdown lmtest leaps aplpack # Rcmdr optional dependencies
    ]; })
```
What do you think?
