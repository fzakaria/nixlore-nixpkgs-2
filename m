From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtensorflow-bin: drop
Date: Sun, 25 Sep 2022 13:58:59 +0000
Message-ID: <192879.rc979410836@nixpkgs.nixlore.dev>
In-Reply-To: <192879.rc979393919@nixpkgs.nixlore.dev>
References: <192879@nixpkgs.nixlore.dev> <192879.rc979393919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192879#discussion_r979410836
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
> @@ -23,10 +23,7 @@ in
>  {
>    tensorflow-proto = doJailbreak (setTensorflowSourceRoot "tensorflow-proto" super.tensorflow-proto);
>  
> -  tensorflow = (setTensorflowSourceRoot "tensorflow" super.tensorflow).override {
> -    # the "regular" Python package does not seem to include the binary library
> -    libtensorflow = pkgs.libtensorflow-bin;
> -  };
> +  tensorflow = setTensorflowSourceRoot "tensorflow" super.tensorflow;

Your change + explanation in this file seems sane. imo you can go ahead and ignore the error. If someone needs the package they are welcome to fix it/check if it works.
