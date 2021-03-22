From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Mon, 22 Mar 2021 18:14:53 +0000
Message-ID: <115857.c804285099@nixpkgs.nixlore.dev>
In-Reply-To: <115857@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#issuecomment-804285099
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails. I've added a `tee /dev/console` but I don't understand why. I've pasted the log below.

Log
```
docker: must succeed: docker inspect layered-bulk-layer | tee /dev/console | /nix/store/n44q2rz1vbamax4c0dli3rlijw8f8xsb-jq-1.6-bin/bin/jq -r '.[] | .RootFS.Layers | .[]'
docker # [
docker #     {
docker #         "Id": "sha256:96ea5f8cef2e54ce37ea13a59f06af4c2ec8765e01785bca4b1c8b5d5607fac2",
docker #         "RepoTags": [
docker #             "layered-bulk-layer:latest"
docker #         ],
docker #         "RepoDigests": [],
docker #         "Parent": "",
docker #         "Comment": "store paths: ['/nix/store/qian05y4jhs6f14kc6ysizs0fa0z8zb7-layered-bulk-layer-customisation-layer']",
docker #         "Created": "1970-01-01T00:00:01Z",
docker #         "Container": "",
docker #         "ContainerConfig": {
docker #             "Hostname": "",
docker #             "Domainname": "",
docker #             "User": "",
docker #             "AttachStdin": false,
docker #             "AttachStdout": false,
docker #             "AttachStderr": false,
docker #             "Tty": false,
docker #             "OpenStdin": false,
docker #             "StdinOnce": false,
docker #             "Env": null,
docker #             "Cmd": null,
docker #             "Image": "",
docker #             "Volumes": null,
docker #             "WorkingDir": "",
docker #             "Entrypoint": null,
docker #             "OnBuild": null,
docker #             "Labels": null
docker #         },
docker #         "DockerVersion": "",
docker #         "Author": "",
docker #         "Config": {
docker #             "Hostname": "",
docker #             "Domainname": "",
docker #             "User": "",
docker #             "AttachStdin": false,
docker #             "AttachStdout": false,
docker #             "AttachStderr": false,
docker #             "Tty": false,
docker #             "OpenStdin": false,
docker #             "StdinOnce": false,
docker #             "Env": null,
docker #             "Cmd": null,
docker #             "Image": "",
docker #             "Volumes": null,
docker #             "WorkingDir": "",
docker #             "Entrypoint": null,
docker #             "OnBuild": null,
docker #             "Labels": null
docker #         },
docker #         "Architecture": "amd64",
docker #         "Os": "linux",
docker #         "Size": 69853284,
docker #         "VirtualSize": 69853284,
docker #         "GraphDriver": {
docker #             "Data": {
docker #                 "LowerDir": "/var/lib/docker/overlay2/09b683b38750b2bcc0c7d2ed89bc0c20084ea93b9f02b32d1c5b1a0f39a2178e/diff:/var/lib/docker/overlay2/cae7ef9db2df568be87dabfb02b345f6979e350c4294e41aef98035b6ecb5355/diff:/var/lib/docker/overlay2/2a54c6e8f609d9b76c0816298edbae2a06c39fe309a8347b5d63c32c82fb60a9/diff",
docker #                 "MergedDir": "/var/lib/docker/overlay2/bd6c9a750e6134b980d60d61daf67dd9c0f903e66e3c3616ebad1f0028e6503c/merged",
docker #                 "UpperDir": "/var/lib/docker/overlay2/bd6c9a750e6134b980d60d61daf67dd9c0f903e66e3c3616ebad1f0028e6503c/diff",
docker #                 "WorkDir": "/var/lib/docker/overlay2/bd6c9a750e6134b980d60d61daf67dd9c0f903e66e3c3616ebad1f0028e6503c/work"
docker #             },
docker #             "Name": "overlay2"
docker #         },
docker #         "RootFS": {
docker #             "Type": "layers",
docker #             "Layers": [
docker #                 "sha256:1058fe05daba41367d07c4ef55800a023a86e6ce2fb2a06913eb127072ab9206",
docker #                 "sha256:6a2d83650827f8cd891857e764c30a0f3c18fa54074e78394afbfb0e75687204",
docker #                 "sha256:1058fe05daba41367d07c4ef55800a023a86e6ce2fb2a06913eb127072ab9206",
docker #                 "sha256:6a2d83650827f8cd891857e764c30a0f3c18fa54074e78394afbfb0e75687204"
docker #             ]
docker #         },
docker #         "Metadata": {
docker #             "LastTagTime": "0001-01-01T00:00:00Z"
docker #         }
docker #     }
docker # ]
(0.17 seconds)
Test "Ensure the bulk layer with a base image respects the number of maxLayers" failed with error: ""

```
