From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simplisafe-python: 11.0.2 -> 11.0.3
Date: Wed, 04 Aug 2021 10:40:56 +0000
Message-ID: <132590.c892554168@nixpkgs.nixlore.dev>
In-Reply-To: <132590@nixpkgs.nixlore.dev>
References: <132590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132590#issuecomment-892554168
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the following test:
```
_______________________ test_request_error_failed_retry ________________________

self = <simplipy.api.API object at 0x7ffff57e7700>, method = 'get'
endpoint = 'users/12345/subscriptions'
kwargs = {'headers': {'Authorization': 'Bearer abcde12345', 'Content-Type': 'application/json; charset=utf-8', 'Host': 'api.sim...X 10_15_6) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.1.2 Safari/605.1.15'}, 'params': {'activeOnly': 'true'}}
use_running_session = True
session = <aiohttp.client.ClientSession object at 0x7ffff5883b80>
data = {'error': 'Conflict'}
resp = <ClientResponse(https://api.simplisafe.com/v1/users/12345/subscriptions?activeOnly=true) [409 Conflict]>
<CIMultiDict('Content-Type': 'application/json')>

message = 'Conflict'

    async def _request(  # pylint: disable=too-many-branches
        self, method: str, endpoint: str, **kwargs: Dict[str, Any]
    ) -> Dict[str, Any]:
        """Execute an API request.

        :param method: The HTTP method to use
        :type method: ``str``
        :param endpoint: The relative SimpliSafe API endpoint to hit
        :type endpoint: ``str``
        :param request_retries: The default number of request retries to use
        :type request_retries: ``int``
        :param request_retry_interval: The default retry delay
        :type request_retry_interval: ``int``
        :rtype: ``dict``
        """
        kwargs.setdefault("headers", {})
        if self._access_token:
            kwargs["headers"]["Authorization"] = f"Bearer {self._access_token}"
        kwargs["headers"]["Content-Type"] = "application/json; charset=utf-8"
        kwargs["headers"]["Host"] = API_URL_HOSTNAME
        kwargs["headers"]["User-Agent"] = DEFAULT_USER_AGENT

        use_running_session = self._session and not self._session.closed

        if use_running_session:
            session = self._session
        else:
            session = ClientSession(timeout=ClientTimeout(total=DEFAULT_TIMEOUT))

        assert session

        data: Union[Dict[str, Any], str] = {}
        try:
            async with session.request(
                method, f"{API_URL_BASE}/{endpoint}", **kwargs
            ) as resp:
                try:
                    data = await resp.json(content_type=None)
                except JSONDecodeError:
                    message = await resp.text()
                    data = {"error": message}

                if isinstance(data, str):
                    # In some cases, the SimpliSafe API will return a quoted string
                    # in its response body (e.g., "\"Unauthorized\""), which is
                    # technically valid JSON. Additionally, SimpliSafe sets that
                    # response's Content-Type header to application/json (#smh).
                    # Together, these factors will allow a non-true-JSON  payload to
                    # escape the try/except above. So, if we get here, we use the
                    # string value (with quotes removed) to raise an error:
                    message = data.replace('"', "")
                    data = {"error": message}

>               resp.raise_for_status()

simplipy/api.py:232:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <ClientResponse(https://api.simplisafe.com/v1/users/12345/subscriptions?activeOnly=true) [409 Conflict]>
<CIMultiDict('Content-Type': 'application/json')>


    def raise_for_status(self) -> None:
        if 400 <= self.status:
            # reason should always be not None for a started response
            assert self.reason is not None
            self.release()
>           raise ClientResponseError(
                self.request_info,
                self.history,
                status=self.status,
                message=self.reason,
                headers=self.headers,
            )
E           aiohttp.client_exceptions.ClientResponseError: 409, message='Conflict', url=<Mock name='mock.real_url' id='140737311294032'>

/nix/store/nwhbiz44h828pwkqa11zsg4imn3ly59i-python3.9-aiohttp-3.7.4.post0/lib/python3.9/site-packages/aiohttp/client_reqrep.py:1000: ClientResponseError

The above exception was the direct cause of the following exception:

server = <aioresponses.core.aioresponses object at 0x7ffff5a1d1c0>

    async def test_request_error_failed_retry(server):
        """Test that a RequestError that fails multiple times still raises."""
        server.get(
            f"https://api.simplisafe.com/v1/users/{TEST_SUBSCRIPTION_ID}/subscriptions?activeOnly=true",
            status=409,
            payload="Conflict",
        )
        server.get(
            f"https://api.simplisafe.com/v1/users/{TEST_SUBSCRIPTION_ID}/subscriptions?activeOnly=true",
            status=409,
            payload="Conflict",
        )
        server.get(
            f"https://api.simplisafe.com/v1/users/{TEST_SUBSCRIPTION_ID}/subscriptions?activeOnly=true",
            status=409,
            payload="Conflict",
        )

        async with aiohttp.ClientSession() as session:
            simplisafe = await get_api(
                TEST_EMAIL,
                TEST_PASSWORD,
                session=session,
                client_id=TEST_CLIENT_ID,
                # We set a zero retry interval so that this test doesn't lag:
                request_retry_interval=0,
            )
            assert simplisafe._client_id == TEST_CLIENT_ID

            with pytest.raises(RequestError):
>               _ = await simplisafe.get_systems()

tests/test_api.py:225:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
simplipy/api.py:286: in get_systems
    await self.update_subscription_data()
simplipy/api.py:314: in update_subscription_data
    subscription_resp = await self.request(
/nix/store/aykl3kf4sx03h03fy2w57291iyf4dk7l-python3.9-backoff-1.11.1/lib/python3.9/site-packages/backoff/_async.py:133: in retry
    ret = await target(*args, **kwargs)
/nix/store/aykl3kf4sx03h03fy2w57291iyf4dk7l-python3.9-backoff-1.11.1/lib/python3.9/site-packages/backoff/_async.py:133: in retry
    ret = await target(*args, **kwargs)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <simplipy.api.API object at 0x7ffff57e7700>, method = 'get'
endpoint = 'users/12345/subscriptions'
kwargs = {'headers': {'Authorization': 'Bearer abcde12345', 'Content-Type': 'application/json; charset=utf-8', 'Host': 'api.sim...X 10_15_6) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.1.2 Safari/605.1.15'}, 'params': {'activeOnly': 'true'}}
use_running_session = True
session = <aiohttp.client.ClientSession object at 0x7ffff5883b80>
data = {'error': 'Conflict'}
resp = <ClientResponse(https://api.simplisafe.com/v1/users/12345/subscriptions?activeOnly=true) [409 Conflict]>
<CIMultiDict('Content-Type': 'application/json')>

message = 'Conflict'

    async def _request(  # pylint: disable=too-many-branches
        self, method: str, endpoint: str, **kwargs: Dict[str, Any]
    ) -> Dict[str, Any]:
        """Execute an API request.

        :param method: The HTTP method to use
        :type method: ``str``
        :param endpoint: The relative SimpliSafe API endpoint to hit
        :type endpoint: ``str``
        :param request_retries: The default number of request retries to use
        :type request_retries: ``int``
        :param request_retry_interval: The default retry delay
        :type request_retry_interval: ``int``
        :rtype: ``dict``
        """
        kwargs.setdefault("headers", {})
        if self._access_token:
            kwargs["headers"]["Authorization"] = f"Bearer {self._access_token}"
        kwargs["headers"]["Content-Type"] = "application/json; charset=utf-8"
        kwargs["headers"]["Host"] = API_URL_HOSTNAME
        kwargs["headers"]["User-Agent"] = DEFAULT_USER_AGENT

        use_running_session = self._session and not self._session.closed

        if use_running_session:
            session = self._session
        else:
            session = ClientSession(timeout=ClientTimeout(total=DEFAULT_TIMEOUT))

        assert session

        data: Union[Dict[str, Any], str] = {}
        try:
            async with session.request(
                method, f"{API_URL_BASE}/{endpoint}", **kwargs
            ) as resp:
                try:
                    data = await resp.json(content_type=None)
                except JSONDecodeError:
                    message = await resp.text()
                    data = {"error": message}

                if isinstance(data, str):
                    # In some cases, the SimpliSafe API will return a quoted string
                    # in its response body (e.g., "\"Unauthorized\""), which is
                    # technically valid JSON. Additionally, SimpliSafe sets that
                    # response's Content-Type header to application/json (#smh).
                    # Together, these factors will allow a non-true-JSON  payload to
                    # escape the try/except above. So, if we get here, we use the
                    # string value (with quotes removed) to raise an error:
                    message = data.replace('"', "")
                    data = {"error": message}

                resp.raise_for_status()
        except ClientError as err:
            assert isinstance(data, dict)

            # If we get an "error" related to MFA, the response body data is
            # necessary for continuing on, so we swallow the error and return
            # that data:
            if data.get("error") == "mfa_required":
                return data

            if data.get("type") == "NoRemoteManagement":
                raise EndpointUnavailableError(
                    f"Endpoint unavailable in plan: {endpoint}"
                ) from err

            if "401" in str(err):
                if not self._access_token:
                    raise InvalidCredentialsError("Invalid username/password") from err
                raise CredentialsExpiredError(err) from err

            if "403" in str(err):
>               raise InvalidCredentialsError("Unauthorized") from err
E               simplipy.errors.InvalidCredentialsError: Unauthorized

simplipy/api.py:253: InvalidCredentialsError
------------------------------ Captured log call -------------------------------
INFO     backoff:_common.py:104 Backing off _request(...) for 0.0s (simplipy.errors.RequestError: 409, message='Conflict', url=<Mock name='mock.real_url' id='140737312386976'>)
INFO     backoff:_common.py:104 Backing off _request(...) for 0.0s (simplipy.errors.RequestError: 409, message='Conflict', url=<Mock name='mock.real_url' id='140737312386592'>)
=========================== short test summary info ============================
FAILED tests/test_api.py::test_request_error_failed_retry - simplipy.errors.I...
========================= 1 failed, 55 passed in 2.04s =========================
```
