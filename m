From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meshcentral agent
Date: Tue, 03 Jun 2025 08:22:11 +0000
Message-ID: <167527.c2934092765@nixpkgs.nixlore.dev>
In-Reply-To: <167527@nixpkgs.nixlore.dev>
References: <167527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167527#issuecomment-2934092765
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I just use `nix-init`, I get his file
```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
}:

stdenv.mkDerivation rec {
  pname = "mesh-agent";
  version = "1.1.0";

  src = fetchFromGitHub {
    owner = "Ylianst";
    repo = "MeshAgent";
    rev = "MeshCentral_v${version}";
    hash = "sha256-mppTMYUT+aSj2j4NNAiyimO8hEozHEIrmqNKaucnn6U=";
  };

  meta = {
    description = "MeshAgent used along with MeshCentral to remotely manage computers. Many variations of the background management agent are included as binaries in the MeshCentral project";
    homepage = "https://github.com/Ylianst/MeshAgent";
    license = lib.licenses.unfree; # FIXME: nix-init did not find a license
    maintainers = with lib.maintainers; [ ];
    mainProgram = "mesh-agent";
    platforms = lib.platforms.all;
  };
}
```
Then I build it:
```
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
```
The relevant errors:
```

meshcore/agentcore.c:2023:71: error: 'MESH_AGENTID' undeclared (first use in this function); did you mean 'MESH_AGENT_PTR'?
 2023 |                 ILibDuktape_CreateReadonlyProperty_int(ctx, "ARCHID", MESH_AGENTID);
      |                                                                       ^~~~~~~~~~~~
./microscript/ILibDuktape_Helpers.h:215:92: note: in definition of macro 'ILibDuktape_CreateReadonlyProperty_int'
  215 | #define ILibDuktape_CreateReadonlyProperty_int(ctx, propName, propValue) duk_push_int(ctx, propValue);ILibDuktape_CreateReadonlyProperty_SetEnumerable(ctx, propName, 1)
      |                                                                                            ^~~~~~~~~
meshcore/agentcore.c:2023:71: note: each undeclared identifier is reported only once for each function it appears in
 2023 |                 ILibDuktape_CreateReadonlyProperty_int(ctx, "ARCHID", MESH_AGENTID);
      |                                                                       ^~~~~~~~~~~~
./microscript/ILibDuktape_Helpers.h:215:92: note: in definition of macro 'ILibDuktape_CreateReadonlyProperty_int'
  215 | #define ILibDuktape_CreateReadonlyProperty_int(ctx, propName, propValue) duk_push_int(ctx, propValue);ILibDuktape_CreateReadonlyProperty_SetEnumerable(ctx, propName, 1)
      |                                                                                            ^~~~~~~~~
In file included from ./microstack/ILibParsers.h:81,
                 from meshcore/agentcore.h:32,
                 from meshcore/agentcore.c:27:
meshcore/agentcore.c: In function 'MeshServer_SendAgentInfo':
meshcore/agentcore.c:2662:31: error: 'MESH_AGENTID' undeclared (first use in this function); did you mean 'MESH_AGENT_PTR'?
 2662 |         info->agentId = htonl(MESH_AGENTID);
      |                               ^~~~~~~~~~~~
meshcore/agentcore.c: In function 'MeshAgent_Create':
meshcore/agentcore.c:4488:45: error: 'MESH_AGENTID' undeclared (first use in this function); did you mean 'MESH_AGENT_PTR'?
 4488 |         retVal->agentID = (AgentIdentifiers)MESH_AGENTID;
      |                                             ^~~~~~~~~~~~
      |                                             MESH_AGENT_PTR
make: *** [<builtin>: meshcore/agentcore.o] Error 1
error: builder for '/nix/store/nr80vg49wqcyr35c2ld3d5jl4fdijzn3-mesh-agent-1.1.0.drv' failed with exit code 2;
       last 25 log lines:
       > meshcore/agentcore.c:2023:71: error: 'MESH_AGENTID' undeclared (first use in this function); did you mean 'MESH_AGENT_PTR'?
       >  2023 |                 ILibDuktape_CreateReadonlyProperty_int(ctx, "ARCHID", MESH_AGENTID);
       >       |                                                                       ^~~~~~~~~~~~
       > ./microscript/ILibDuktape_Helpers.h:215:92: note: in definition of macro 'ILibDuktape_CreateReadonlyProperty_int'
       >   215 | #define ILibDuktape_CreateReadonlyProperty_int(ctx, propName, propValue) duk_push_int(ctx, propValue);ILibDuktape_CreateReadonlyProperty_SetEnumerable(ctx, propName, 1)
       >       |                                                                                            ^~~~~~~~~
       > meshcore/agentcore.c:2023:71: note: each undeclared identifier is reported only once for each function it appears in
       >  2023 |                 ILibDuktape_CreateReadonlyProperty_int(ctx, "ARCHID", MESH_AGENTID);
       >       |                                                                       ^~~~~~~~~~~~
       > ./microscript/ILibDuktape_Helpers.h:215:92: note: in definition of macro 'ILibDuktape_CreateReadonlyProperty_int'
       >   215 | #define ILibDuktape_CreateReadonlyProperty_int(ctx, propName, propValue) duk_push_int(ctx, propValue);ILibDuktape_CreateReadonlyProperty_SetEnumerable(ctx, propName, 1)
       >       |                                                                                            ^~~~~~~~~
       > In file included from ./microstack/ILibParsers.h:81,
       >                  from meshcore/agentcore.h:32,
       >                  from meshcore/agentcore.c:27:
       > meshcore/agentcore.c: In function 'MeshServer_SendAgentInfo':
       > meshcore/agentcore.c:2662:31: error: 'MESH_AGENTID' undeclared (first use in this function); did you mean 'MESH_AGENT_PTR'?
       >  2662 |         info->agentId = htonl(MESH_AGENTID);
       >       |                               ^~~~~~~~~~~~
       > meshcore/agentcore.c: In function 'MeshAgent_Create':
       > meshcore/agentcore.c:4488:45: error: 'MESH_AGENTID' undeclared (first use in this function); did you mean 'MESH_AGENT_PTR'?
       >  4488 |         retVal->agentID = (AgentIdentifiers)MESH_AGENTID;
       >       |                                             ^~~~~~~~~~~~
       >       |                                             MESH_AGENT_PTR
       > make: *** [<builtin>: meshcore/agentcore.o] Error 1
       For full logs, run:
         nix log /nix/store/nr80vg49wqcyr35c2ld3d5jl4fdijzn3-mesh-agent-1.1.0.drv
```
