From: "javier-hcp" <javier-hcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv fails if Gemfile uses File.read to read ruby version from .ruby-version
Date: Mon, 11 Sep 2023 15:26:15 +0000
Message-ID: <181693.c1714114877@nixpkgs.nixlore.dev>
In-Reply-To: <181693@nixpkgs.nixlore.dev>
References: <181693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181693#issuecomment-1714114877
X-GitHub-Login: javier-hcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is is now that bundler supports a file argument when declaring a version in the Gemfile. ej
```
# Gemfile
ruby file: '.ruby-version'
```

If the file is not present this results in the validate_ruby! in bundler to fail as it thinks the version specified is the empty string?

```
/nix/store/zxrjx7v9q26k9g2bwy3v3zrd9qmksd62-bundler-2.4.13/lib/ruby/gems/3.2.0/gems/bundler-2.4.13/lib/bundler/definition.rb:442:in `validate_ruby!': Your Ruby version is 3.2.2, but your Gemfile specified  (Bundler::RubyVersionMismatch)
```

I understand the general fix would be to read the Gemfile to see if the ruby invocation using the file: argument and copy that file. I can also see why that would be undersirable. Is there a way to tell bundlerEnv to also copy the .ruby-version file? maybe specificing a src attribute?
