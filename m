From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python39Packages.python-openstackclient: init at 5.6.0
Date: Sat, 11 Sep 2021 11:02:55 +0000
Message-ID: <137368.rc706598859@nixpkgs.nixlore.dev>
In-Reply-To: <137368.patch.b125cedcc180@nixpkgs.nixlore.dev>
References: <137368@nixpkgs.nixlore.dev> <137368.patch.b125cedcc180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137368#discussion_r706598859
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    testscenarios
> +  ];
> +
> +  checkPhase = ''
> +    stestr run -e <(echo "
> +    openstack.tests.unit.cloud.test_image.TestImage.test_create_image_task
> +    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_error_396
> +    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_wait

This test was also failing on my machine

```suggestion
    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_wait
    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails
```
