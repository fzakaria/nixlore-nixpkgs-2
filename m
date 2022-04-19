From: "nepella" <nepella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: documentation is missing
Date: Tue, 19 Apr 2022 20:41:39 +0000
Message-ID: <154283.c1103133706@nixpkgs.nixlore.dev>
In-Reply-To: <154283@nixpkgs.nixlore.dev>
References: <154283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154283#issuecomment-1103133706
X-GitHub-Login: nepella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason that Ri can find the documentation when Ruby.devdoc is loaded with a Nix-shell but not when it's installed in the user profile or system-wide is that, from Nix-shell, Ruby.devdoc adds `${ruby.devdoc}/lib/ruby/site_ruby` to the `RUBYLIB` environment variable. With that set, Ruby loads `${ruby.devdoc}/lib/ruby/site_ruby/rbconfig.rb` on startup, which sets the Ruby variable `RbConfig::CONFIG["ridir"]` to point at the documentation directory.

I'd love to know how to solve this properly, but this worked for me:

```nix
# Inside `home.packages` (or `environment.systemPackages`):
(let
  ruby = ruby_3_0;
  rubyWithPkgs = ruby.withPackages (p: with p; [
    nokogiri
    pry
  ]);
in stdenvNoCC.mkDerivation {
  name = "${ruby.name}-with-packages-and-docs";
  nativeBuildInputs = [ makeWrapper ];
  buildCommand = ''
    for i in ${rubyWithPkgs}/bin/*; do
        makeWrapper "$i" $out/bin/$(basename "$i") \
            --set RUBYLIB ${ruby.devdoc}/lib/ruby/site_ruby
    done

    ln -s ${ruby}/nix-support $out/nix-support
  '';
  preferLocalBuild = true;
  allowSubstitutes = false;
})
```

That also makes documentation available from within Pry.

If the Ruby derivation didn't split out the documentation into a separate output, this wouldn't be a problem. I played with overriding it to install the documentation in the primary output, but that required uglier code and defeated the binary cache. I'm likely missing something here, but it seems to me that breaking Ruby's documentation to save a mere 11 MB is not a good trade.
