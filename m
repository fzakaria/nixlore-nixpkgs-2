From: "Magellol" <Magellol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Fri, 29 Mar 2024 00:07:00 +0000
Message-ID: <241558.c2026351285@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-2026351285
X-GitHub-Login: Magellol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, It doesn't look like I can build this on `aarch64-darwin` :/ — Anyone has an idea? I'm not super knowledgeable with the ins and outs of python.
```
error: builder for '/nix/store/j5m87whdmc1ryjy21l99r0rinf3rzmlz-python3.11-gradio-client-0.10.1.drv' failed with exit code 4;
       last 10 log lines:
       > /nix/store/9nasxys60wirmhqs07akfb68n83pip6x-python3.11-gradio-sans-client-4.20.1/lib/python3.11/site-packages/gradio/routes.py:81: in <module>
       >     from gradio.server_messages import (
       > /nix/store/9nasxys60wirmhqs07akfb68n83pip6x-python3.11-gradio-sans-client-4.20.1/lib/python3.11/site-packages/gradio/server_messages.py:64: in <module>
       >     class UnexpectedErrorMessage(BaseModel):
       > /nix/store/9nasxys60wirmhqs07akfb68n83pip6x-python3.11-gradio-sans-client-4.20.1/lib/python3.11/site-packages/gradio/server_messages.py:65: in UnexpectedErrorMessage
       >     msg: Literal[ServerMessage.unexpected_error] = ServerMessage.unexpected_error
       > /nix/store/c05vbvkjxarxkws9zkwrcwrzlsx9nd68-python3-3.11.8/lib/python3.11/enum.py:784: in __getattr__
       >     raise AttributeError(name) from None
       > E   AttributeError: unexpected_error
       > /nix/store/gamm276nsv0l0qm71qhywpz833niaxkx-stdenv-darwin/setup: line 1587: pop_var_context: head of shell_variables not a function context
```
My flake looks like this
```
{
  description = "A flake for pythonification";

  inputs = {
    # Ensure our nixpkgs revision is green in Hydra for both Linux and macOS (i.e. there are
    # prebuilt binaries in the cache):
    #   https://status.nixos.org
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, flake-utils, ... }: flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import nixpkgs {
        inherit system;
      };
    in rec {
      devShell = pkgs.mkShell {
        buildInputs = with pkgs; [
          (python3.withPackages(ps: with ps; [
            gradio-client
          ]))
        ];
      };
    }
  );
}

```
