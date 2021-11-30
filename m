From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package: ilua, nice interactive Lua (as a Jupyter kernel)
Date: Tue, 30 Nov 2021 16:32:39 +0000
Message-ID: <148008.c982805985@nixpkgs.nixlore.dev>
In-Reply-To: <148008@nixpkgs.nixlore.dev>
References: <148008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148008#issuecomment-982805985
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires `txzmq` to be packaged. Here are the instructions:

```
{ lib
, buildPythonPackage
, fetchPypi
, pyzmq
, twisted }:

buildPythonPackage rec {
  pname = "txzmq";
  version = "1.0.0";

  src = fetchPypi {
    inherit version;
    pname = "txZMQ";
    sha256 = "sha256-jWB9C/CcqUYAuOQvByHb5D7lOgRwGCNErHrOfljcYXc=";
  };

  propagatedBuildInputs = [
    pyzmq
    twisted
  ];

  pythonImportsCheck = [ "txzmq" ];

  meta = with lib; {
    description = "Twisted bindings for ZeroMQ";
    homepage = "https://github.com/smira/txZMQ";
    license = licenses.mpl20;
  };
}
```

I tried to package ilua, but I got stuck at [this issue](https://github.com/guysv/ilua/issues/13). I could try to troubleshoot it, but honestly, I have no idea of what to do, as the issue hasn't received any replies.

```
{ buildPythonApplication
, fetchPypi
, jupyter_console
, termcolor
, txzmq }:

buildPythonApplication rec {
  pname = "ilua";
  version = "0.2.1";
  format = "pyproject";

  src = fetchPypi {
    inherit pname version;
    sha256 = "sha256-YxV6xC7GS5NXyMPRZN9YIJxamgP2etwrZUAZjk5PjtU=";
  };

  propagatedBuildInputs = [
    jupyter_console
    termcolor
    txzmq
  ];

  # No tests found
  #doCheck = false;
}
```
