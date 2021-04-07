From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.45 -> 1.19.46
Date: Wed, 07 Apr 2021 19:53:41 +0000
Message-ID: <118750.c815185352@nixpkgs.nixlore.dev>
In-Reply-To: <118750@nixpkgs.nixlore.dev>
References: <118750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118750#issuecomment-815185352
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do a nixpkgs-review of this on `x86_64-darwin`, but it's a large rebuild that trips up on some packages:

```
17 packages marked as broken and skipped:
aws-sam-cli awsebcli mlflow-server python38Packages.cartopy python38Packages.flower python38Packages.geopandas python38Packages.labelbox python38Packages.osmnx python38Packages.tensorboardx python39Packages.cartopy python39Packages.flower python39Packages.geopandas python39Packages.labelbox python39Packages.osmnx python39Packages.tensorboardx streamlit tts

13 packages failed to build:
aws-adfs elasticsearch-curator python38Packages.ec2instanceconnectcli python38Packages.hass-nabucasa python38Packages.slack-sdk python39Packages.aws-adfs python39Packages.ec2instanceconnectcli python39Packages.scrapy python39Packages.scrapy-deltafetch python39Packages.scrapy-fake-useragent python39Packages.scrapy-splash python39Packages.slack-sdk sourcehut.metasrht

106 packages built:
aws-google-auth aws-mfa awscli awslogs barman buildbot buildbot-full buildbot-ui checkov cloud-custodian credstash duplicity duply dvc-with-remotes git-remote-codecommit iceshelf lexicon luigi mapproxy nixops python38Packages.aiobotocore python38Packages.aws-sam-translator python38Packages.aws-xray-sdk python38Packages.boto3 python38Packages.botocore python38Packages.celery python38Packages.certbot-dns-route53 python38Packages.cfn-lint python38Packages.chalice python38Packages.django-anymail python38Packages.django-raster python38Packages.djmail python38Packages.fiona python38Packages.flowlogs_reader python38Packages.fs-s3fs python38Packages.gensim python38Packages.gradient python38Packages.kombu python38Packages.mapbox python38Packages.moto python38Packages.pycognito python38Packages.pynamodb python38Packages.rasterio python38Packages.s3fs python38Packages.s3transfer python38Packages.sagemaker python38Packages.sapi-python-client python38Packages.scrapy python38Packages.scrapy-deltafetch python38Packages.scrapy-fake-useragent python38Packages.scrapy-splash python38Packages.serverlessrepo python38Packages.slicedimage python38Packages.smart_open python38Packages.snowflake-connector-python python38Packages.snowflake-sqlalchemy python38Packages.warrant python39Packages.aiobotocore python39Packages.aws-sam-translator python39Packages.aws-xray-sdk python39Packages.boto3 python39Packages.botocore python39Packages.buildbot python39Packages.buildbot-full python39Packages.buildbot-ui python39Packages.celery python39Packages.certbot-dns-route53 python39Packages.cfn-lint python39Packages.chalice python39Packages.credstash python39Packages.django-anymail python39Packages.django-raster python39Packages.djmail python39Packages.fiona python39Packages.flowlogs_reader python39Packages.fs-s3fs python39Packages.gradient python39Packages.hass-nabucasa python39Packages.kombu python39Packages.mapbox python39Packages.moto python39Packages.pycognito python39Packages.pynamodb python39Packages.rasterio python39Packages.s3fs python39Packages.s3transfer python39Packages.sagemaker python39Packages.sapi-python-client python39Packages.serverlessrepo python39Packages.slicedimage python39Packages.snowflake-connector-python python39Packages.snowflake-sqlalchemy python39Packages.warrant s3bro s4cmd snakemake sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.hubsrht sourcehut.listssrht sourcehut.mansrht sourcehut.pastesrht sourcehut.todosrht ssm-session-manager-plugin
```

However, all of the failed builds up there are also already failing on Hydra trunk. I also interrupted an extremely long test of `weasyprint`, which is a dependency of one of those failures, I assume.

I did do a quick test of `aws s3api list-buckets` and that worked fine.
