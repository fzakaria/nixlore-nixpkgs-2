From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vector: add module
Date: Sat, 21 Nov 2020 20:43:43 +0000
Message-ID: <103393.c731634100@nixpkgs.nixlore.dev>
In-Reply-To: <103393@nixpkgs.nixlore.dev>
References: <103393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103393#issuecomment-731634100
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Good job working on an upstream module! :+1: 

Have you considered using `vector validate` for buildtime validation of Vector config?

I do something like this in my private module:

```
validateConfig = file: pkgs.runCommand "validate-vector-conf" {} ''
    ${pkgs.vector}/bin/vector validate --no-topology --no-environment "${file}"
    ln -s "${file}" "$out"
  '';
```


`ExecStart="${pkgs.vector}/bin/vector --config ${validateConfig conf}"`
