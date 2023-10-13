From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow : fails to query SGE queue
Date: Fri, 13 Oct 2023 08:05:58 +0000
Message-ID: <192396.c1761085634@nixpkgs.nixlore.dev>
In-Reply-To: <192396@nixpkgs.nixlore.dev>
References: <192396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192396#issuecomment-1761085634
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: the following derivation works when starting nextflow from an interactive node.
```
  postFixup = ''
    wrapProgram $out/bin/nextflow \
      --prefix PATH : ${lib.makeBinPath nativeBuildInputs} \
      --set JAVA_HOME ${openjdk17.home} \
      --add-flags "-c ${nextflow-config}" \
      --set NXF_OPTS "-D\"user.name=\$USER\""
  '';
```
However, if nextflow is started from a compute node, the issue is still there.
