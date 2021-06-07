From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bundler warns about non-writable files when in bundlerEnv
Date: Mon, 07 Jun 2021 09:13:02 +0000
Message-ID: <101479.c855757703@nixpkgs.nixlore.dev>
In-Reply-To: <101479@nixpkgs.nixlore.dev>
References: <101479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101479#issuecomment-855757703
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I use a hack to silence the warning:

```nix
{
  bundler_ = ruby: rec {
    inherit ruby;
    name = "${gemName}-${version}";
    gemName = "bundler";
    version = "2.2.11";
    source = {
      remotes = ["https://rubygems.org"];
      sha256 = "1izx6wsjdm6mnbxazgz1z5qbhwrrisbq0np2nmx4ij6lrqjy18jf";
      type = "gem";
    };
    # silence an annoying warning about sudo being needed:
    postInstall = ''
      sed -i -e '/if sudo_needed/I,+2 d' $out/${ruby.gemPath}/gems/${gemName}-${version}/lib/bundler.rb
    '';
  };

  bundler = bundler_ pkgs.ruby_2_7;
}
```
