From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: populated, chowned directories with `nixpkgs.dockerTools.streamLayeredImage`
Date: Thu, 17 Nov 2022 15:43:05 +0000
Message-ID: <192240.c1318827504@nixpkgs.nixlore.dev>
In-Reply-To: <192240@nixpkgs.nixlore.dev>
References: <192240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192240#issuecomment-1318827504
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beyond documentation, I think there needs to be a solution that doesn't require using `runAsRoot` like what you show here:

```
image = dockerTools.streamLayeredImage {
  …
  fromImage = dockerTools.buildImage {
    …
    runAsRoot = …shadowSetup…;
  };
  fakeRootCommands=''
    chown -R myuser:myuser ./home/myuser
  '';
}
```

**Using `runAsRoot` requires kvm**, which means it generally isn't usable in CI pipelines due to lack of KVM on many/most CI runners used professionally. For example, I know GitLab's shared runners don't support KVM. Other than a few prohibitively expensive metal instances, AWS EC2 doesn't support KVM either which means anyone doing their own runners on AWS infrastructure can't use this either.

So at work with our own GitLab runners in AWS I'm able to build images that accomplish this with the "normal" Docker way with a Dockerfile, but it seems like this isn't possible with Nix.
