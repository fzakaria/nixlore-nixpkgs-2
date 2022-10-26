From: "kulabun" <kulabun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions: update_installed_exts.sh generates invalid hashes
Date: Wed, 26 Oct 2022 07:23:14 +0000
Message-ID: <197682.c1291608719@nixpkgs.nixlore.dev>
In-Reply-To: <197682@nixpkgs.nixlore.dev>
References: <197682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197682#issuecomment-1291608719
X-GitHub-Login: kulabun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A solved a problem for myself by changing a format `extensions.nix` file use. I think fixing URL is a right way to do it as fetching it by version only doesn't guarantee consistent result. 

```
    {
      name = "rust-lang-rust-analyzer-0.4.1260";
      src = {
        url = "https://rust-lang.gallerycdn.vsassets.io/extensions/rust-lang/rust-analyzer/0.4.1260/1666745150870/Microsoft.VisualStudio.Services.VSIXPackage";
        sha256 = "0c62ww08ayl6k9zg73lgvs8kzgp0vbq5zinplkbnsmvpmv04xvpw";
        name = "rust-analyzer-rust-lang.zip";
      };
      vscodeExtUniqueId = "rust-lang.rust-analyzer";
    }
```

[Here is how I get the URLs](https://github.com/kulabun/nixconf/blob/main/modules/home-manager/vscode/update-extensions.sh#L46). For extensions that require to provide architecture, I use a hard-coded one. I am not sure how architecture is resolved for the link used in original script and nixpkgs. I will be happy to create MR, but want to get some feedback on my findings and format change(it can prefer URL and fallback to current syntax) proposal before I jump into that.
