From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: No module named 'azure.keyvault.keys'
Date: Fri, 20 Jan 2023 15:09:04 +0000
Message-ID: <167177.c1398529315@nixpkgs.nixlore.dev>
In-Reply-To: <167177@nixpkgs.nixlore.dev>
References: <167177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167177#issuecomment-1398529315
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by `azure-cli`'s mix of namespace and non-namespace packages: [`azure-keyvault-administration`](https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/keyvault/azure-keyvault-administration), [`azure-keyvault-keys`](https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/keyvault/azure-keyvault-keys) and [`azure-keyvault-secrets`](https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/keyvault/azure-keyvault-secrets) use `azure.keyvault` as a namespace, but [`azure-keyvault`](https://github.com/Azure/azure-sdk-for-python/tree/azure-keyvault_1.1.0/azure-keyvault) (in the version required by `azure-cli`) uses `azure.keyvault` as a regular package with a `__init__.py` (with contents, so it cannot simply be deleted to make a namespace package out of it).

One fix could be to make one Python environment with all dependencies installed (e.g. `python.withPackages`).
