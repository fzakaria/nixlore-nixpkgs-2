From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.gradient: 1.4.0 -> 1.4.1
Date: Sun, 07 Feb 2021 02:40:48 +0000
Message-ID: <112057.r584934960@nixpkgs.nixlore.dev>
In-Reply-To: <112057@nixpkgs.nixlore.dev>
References: <112057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112057#pullrequestreview-584934960
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The tests, the import check, the resulting executable all fail like this. This package needs work. @thoughtpolice
```pytb
[nix-shell:~/.cache/nixpkgs-review/pr-112057]$ ./results/python38Packages.gradient/bin/gradient 
Traceback (most recent call last):
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/bin/.gradient-wrapped", line 6, in <module>
    from gradient import main
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/__init__.py", line 4, in <module>
    from .api_sdk import *
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/__init__.py", line 1, in <module>
    from .clients import *
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/clients/__init__.py", line 1, in <module>
    from .clusters import ClustersClient
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/clients/clusters.py", line 1, in <module>
    from .base_client import BaseClient
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/clients/base_client.py", line 4, in <module>
    from ..repositories.common import BaseRepository
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/repositories/__init__.py", line 1, in <module>
    from .clusters import ListClusters
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/repositories/clusters.py", line 5, in <module>
    from ..repositories.common import GetResource, ListResources
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/repositories/common.py", line 10, in <module>
    from .. import serializers, sdk_exceptions
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/serializers/__init__.py", line 6, in <module>
    from .experiment import BaseExperimentSchema, MultiNodeExperimentSchema, SingleNodeExperimentSchema, \
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/serializers/experiment.py", line 5, in <module>
    from . import experiment_dataset
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/serializers/experiment_dataset.py", line 15, in <module>
    class ExperimentDatasetSchema(BaseSchema):
  File "/nix/store/jcv8wwi0ph78cfhkmwxy7wwr8bxwh9jp-python3.8-gradient-1.4.1/lib/python3.8/site-packages/gradient/api_sdk/serializers/experiment_dataset.py", line 26, in ExperimentDatasetSchema
    tags = ma.fields.Nested(TagSchema, only="name", many=True, load_only=True)
  File "/nix/store/2f7ynywwrw2isz3wp48n20y9wxnrbzmv-python3.8-marshmallow-3.9.1/lib/python3.8/site-packages/marshmallow/fields.py", line 489, in __init__
    raise StringNotCollectionError('"only" should be a collection of strings.')
marshmallow.exceptions.StringNotCollectionError: "only" should be a collection of strings.
```
