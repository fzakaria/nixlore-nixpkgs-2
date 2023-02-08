From: "DerekMaffett" <DerekMaffett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk - install additional components: gcloud components install cloud-build-local
Date: Wed, 08 Feb 2023 03:30:32 +0000
Message-ID: <99280.c1421941592@nixpkgs.nixlore.dev>
In-Reply-To: <99280@nixpkgs.nixlore.dev>
References: <99280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99280#issuecomment-1421941592
X-GitHub-Login: DerekMaffett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: This may actually be unrelated to nix - multiple versions of google cloud sdk seem to also produce this issue when installed manually. 

I noticed an issue with a separate component - cloud-run-proxy

It seems to install fine with `(google-cloud-sdk.withExtraComponents ([google-cloud-sdk.components.cloud-run-proxy]))`, and the executable is added to the bin, but trying to run `cloud-run-proxy` causes a command not found error - so far as I can tell, the symlink in the store that's being pointed to appears to simply point to itself, but with no actual executable anywhere. 

```
ERROR: (gcloud.beta.run.services.proxy) Error executing command on [cloud-run-proxy]: [/nix/store/vh0vainhfkp83dilxp60fsx3pjipd24s-google-cloud-sdk-408.0.1/google-cloud-sdk/bin/cloud-run-proxy: command not found]
```

I'm not sure if there's something I'm missing for the installation of components? `gcloud components list` does claim that Cloud Run Proxy is installed.
